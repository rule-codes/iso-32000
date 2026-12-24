import Byte
import Cardinal
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Ordinal
import Testing

@Suite
struct `ISO.32000.2.Action Tests` {

    typealias Action = ISO.`32000`.`2`.Action

    static let two = Ordinal(UInt(2))

    @Test
    func `The additional actions of an annotation and a field keep their triggers`() {
        let script = Action.JavaScript(script: "a")
        let other = Action.JavaScript(script: "b")
        let annotation = Action.AnnotationTriggers(cursorEnter: script, pageInvisible: other)
        #expect(annotation.cursorEnter == script)
        #expect(annotation.pageInvisible == other)
        #expect(annotation.blur == nil)
        let field = Action.FormFieldTriggers(keystroke: script, calculate: other)
        #expect(field.keystroke == script)
        #expect(field.calculate == other)
        #expect(field.validate == nil)
    }

    @Test
    func `The actions that go somewhere keep where`() {
        let destination = ISO.`32000`.`2`.Destination.fit(page: 1)
        let file: ISO.`32000`.`2`.File.Specification = "other.pdf"
        #expect(Action.GoTo(destination: destination).destination == destination)
        #expect(Action.GoTo(destination: destination).structureDestination == nil)
        let remote = Action.GoToR(file: file, destination: destination, newWindow: true)
        #expect(remote.file == file && remote.newWindow == true)
        #expect(Action.GoToDp(dpart: Self.two).dpart == 2)
        let target = Action.GoTo.Embedded.Target(
            relation: .child,
            name: "a",
            pageNumber: Self.two,
            annotationIndex: Self.two,
            next: .init(relation: .parent)
        )
        #expect(target.pageNumber == 2 && target.annotationIndex == 2)
        #expect(target.next?.value.relation == .parent)
        let embedded = Action.GoTo.Embedded(destination: destination, file: file, target: target)
        #expect(embedded.file == file && embedded.target == target)
        let thread = Action.Thread(thread: .title("t"), file: file, bead: .index(1))
        #expect(thread.thread == .title("t") && thread.bead == .index(1))
    }

    @Test
    func `A boxed value compares and hashes as its value`() {
        #expect(Action.Box(1) == Action.Box(1))
        #expect(Action.Box(1) != Action.Box(2))
        #expect(Set([Action.Box(1), Action.Box(1)]).count == 1)
    }

    @Test
    func `The actions on annotations, fields and media keep their operands`() {
        let command = Action.Execute.Command(type: .javaScript, name: "n", argument: "x")
        #expect(command.name == "n" && command.argument == "x")
        let execute = Action.Execute(annotation: Self.two, command: command)
        #expect(execute.annotation == 2 && execute.command == command)
        let hide = Action.Hide(target: .field("f"), hide: false)
        #expect(hide.target == .field("f") && !hide.hide)
        let change = Action.OCG.StateChange(command: .toggle, ocgs: [4])
        let groups = Action.OCG(state: [change], preserveRB: false)
        #expect(groups.state == [change] && !groups.preserveRB)
        let rendition = Action.Rendition(
            operation: .pause,
            annotation: Self.two,
            rendition: Ordinal(UInt(3)),
            javaScript: "s"
        )
        #expect(rendition.annotation == 2 && rendition.rendition == 3)
        #expect(rendition.operation == .pause && rendition.javaScript == "s")
        let parameters = Action.Transition.Parameters(duration: 2)
        #expect(parameters.duration == 2)
        #expect(Action.Transition(trans: parameters).trans == parameters)
        #expect(Action.Launch.Windows.Path("c.exe").description == "c.exe")
    }

    @Test
    func `The form actions keep their fields`() {
        #expect(ISO.`32000`.`2`.Form.ImportData(file: "a.fdf").file == "a.fdf")
        let reset = ISO.`32000`.`2`.Form.ResetForm(fields: ["a"], exclude: true)
        #expect(reset.fields == ["a"] && reset.exclude)
    }
}
