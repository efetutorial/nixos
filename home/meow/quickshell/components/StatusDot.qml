import qs.services

Txt {
    property int status: -1

    text: "●"
    color: [Theme.red, Theme.green, Theme.yellow, Theme.accent][status] ?? Theme.fgDim
}
