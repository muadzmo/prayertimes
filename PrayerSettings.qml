import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins
import qs.DCommon.Widgets

PluginSettings {
    id: root
    pluginId: "prayerTimes"

    StyledText {
        width: parent.width
        text: "Prayer Times Settings"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "Configure location, calculation method, and display preferences"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    SelectionSetting {
        settingKey: "method"
        label: "Calculation Method"
        description: "Auto selects a calculation method for the coordinates entered below. Location must be entered manually; it is not detected automatically."
        options: [
            { label: "Auto (method for entered coordinates)", value: "" },
            { label: "Jafari / Shia Ithna-Ashari", value: "0" },
            { label: "University of Islamic Sciences, Karachi", value: "1" },
            { label: "Islamic Society of North America", value: "2" },
            { label: "Muslim World League", value: "3" },
            { label: "Umm Al-Qura University, Makkah", value: "4" },
            { label: "Egyptian General Authority of Survey", value: "5" },
            { label: "Institute of Geophysics, University of Tehran", value: "7" },
            { label: "Gulf Region", value: "8" },
            { label: "Kuwait", value: "9" },
            { label: "Qatar", value: "10" },
            { label: "Majlis Ugama Islam Singapura, Singapore", value: "11" },
            { label: "Union Organization islamic de France", value: "12" },
            { label: "Diyanet İşleri Başkanlığı, Turkey", value: "13" },
            { label: "Spiritual Administration of Muslims of Russia", value: "14" },
            { label: "Moonsighting Committee Worldwide", value: "15" },
            { label: "Dubai (experimental)", value: "16" },
            { label: "JAKIM, Malaysia", value: "17" },
            { label: "Tunisia", value: "18" },
            { label: "Algeria", value: "19" },
            { label: "KEMENAG, Indonesia", value: "20" },
            { label: "Morocco", value: "21" },
            { label: "Comunidade Islamica de Lisboa", value: "22" },
            { label: "Ministry of Awqaf, Jordan", value: "23" }
        ]
        defaultValue: ""
    }

    SelectionSetting {
        settingKey: "school"
        label: "Asr Calculation School"
        description: "Juristic school used to calculate the Asr prayer time."
        options: [
            { label: "Shafi (Default)", value: "0" },
            { label: "Hanafi", value: "1" }
        ]
        defaultValue: "0"
    }

    ToggleSetting {
        settingKey: "notificationsEnabled"
        label: "Enable Notifications"
        description: "Show prayer reminders, prayer-time notifications, and API error notifications."
        defaultValue: true
    }

    SelectionSetting {
        settingKey: "notificationUrgency"
        label: "Notification Priority"
        description: "Priority for all Prayer Times notifications. How notifications appear depends on your desktop notification settings."
        options: [
            { label: "Low", value: "low" },
            { label: "Normal", value: "normal" },
            { label: "Critical", value: "critical" }
        ]
        defaultValue: "critical"
    }

    StyledRect {
        width: parent.width
        height: locationColumn.implicitHeight + Theme.spacingL * 2
        radius: Theme.cornerRadius
        color: Theme.surfaceContainerHigh

        Column {
            id: locationColumn
            anchors.fill: parent
            anchors.margins: Theme.spacingL
            spacing: Theme.spacingM

            StyledText {
                text: "Location & Timing"
                font.pixelSize: Theme.fontSizeMedium
                font.weight: Font.Medium
                color: Theme.surfaceText
            }

            StringSetting {
                settingKey: "lat"
                label: "Latitude"
                description: "Enter latitude manually. Default: -6.2088 (Jakarta)"
                defaultValue: "-6.2088"
            }

            StringSetting {
                settingKey: "lon"
                label: "Longitude"
                description: "Enter longitude manually. Default: 106.8456 (Jakarta)"
                defaultValue: "106.8456"
            }

            StringSetting {
                settingKey: "refreshInterval"
                label: "Refresh Interval (minutes)"
                description: "How often to update prayer times from the API"
                defaultValue: "5"
            }

            StringSetting {
                settingKey: "notifyMinutes"
                label: "Notification Threshold (minutes)"
                description: "How many minutes before the next prayer to send a reminder"
                defaultValue: "15"
            }
        }
    }

    StyledRect {
        width: parent.width
        height: offsetColumn.implicitHeight + Theme.spacingL * 2
        radius: Theme.cornerRadius
        color: Theme.surfaceContainerHigh

        Column {
            id: offsetColumn
            anchors.fill: parent
            anchors.margins: Theme.spacingL
            spacing: Theme.spacingM

            StyledText {
                text: "Prayer Time Adjustments"
                font.pixelSize: Theme.fontSizeMedium
                font.weight: Font.Medium
                color: Theme.surfaceText
            }

            StyledText {
                text: "Fine-tune prayer times by adding or subtracting minutes. Use negative values (e.g., -2) to subtract time."
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
                wrapMode: Text.WordWrap
                width: parent.width
            }

            StringSetting {
                settingKey: "tuneImsak"
                label: "Imsak Offset (minutes)"
                description: "Adjust Imsak time (e.g., 2 or -2)"
                defaultValue: "0"
            }

            StringSetting {
                settingKey: "tuneFajr"
                label: "Fajr Offset (minutes)"
                description: "Adjust Fajr time (e.g., 2 or -2)"
                defaultValue: "0"
            }

            StringSetting {
                settingKey: "tuneSunrise"
                label: "Sunrise Offset (minutes)"
                description: "Adjust Sunrise time (e.g., 2 or -2)"
                defaultValue: "0"
            }

            StringSetting {
                settingKey: "tuneDhuhr"
                label: "Dhuhr Offset (minutes)"
                description: "Adjust Dhuhr time (e.g., 2 or -2)"
                defaultValue: "0"
            }

            StringSetting {
                settingKey: "tuneAsr"
                label: "Asr Offset (minutes)"
                description: "Adjust Asr time (e.g., 2 or -2)"
                defaultValue: "0"
            }

            StringSetting {
                settingKey: "tuneMaghrib"
                label: "Maghrib Offset (minutes)"
                description: "Adjust Maghrib time (e.g., 2 or -2)"
                defaultValue: "0"
            }

            StringSetting {
                settingKey: "tuneIsha"
                label: "Isha Offset (minutes)"
                description: "Adjust Isha time (e.g., 2 or -2)"
                defaultValue: "0"
            }
        }
    }

    // ToDo: Fix the SelectionSetting not remembering the selected value under StyledRect object.
    // StyledRect {
    //     width: parent.width
    //     height: calculationColumn.implicitHeight + Theme.spacingL * 2
    //     radius: Theme.cornerRadius
    //     color: Theme.surfaceContainerHigh

    //     Column {
    //         id: calculationColumn
    //         anchors.fill: parent
    //         anchors.margins: Theme.spacingL
    //         spacing: Theme.spacingM

    //         StyledText {
    //             text: "Calculation"
    //             font.pixelSize: Theme.fontSizeMedium
    //             font.weight: Font.Medium
    //             color: Theme.surfaceText
    //         }

    //         SelectionSetting {
    //             settingKey: "method"
    //             label: "Calculation Method"
    //             description: "Auto selects a calculation method for the coordinates entered below. Location must be entered manually; it is not detected automatically."
    //             options: [
    //                 { label: "Auto (method for entered coordinates)", value: "" },
    //                 { label: "Jafari / Shia Ithna-Ashari", value: "0" },
    //                 { label: "University of Islamic Sciences, Karachi", value: "1" },
    //                 { label: "Islamic Society of North America", value: "2" },
    //                 { label: "Muslim World League", value: "3" },
    //                 { label: "Umm Al-Qura University, Makkah", value: "4" },
    //                 { label: "Egyptian General Authority of Survey", value: "5" },
    //                 { label: "Institute of Geophysics, University of Tehran", value: "7" },
    //                 { label: "Gulf Region", value: "8" },
    //                 { label: "Kuwait", value: "9" },
    //                 { label: "Qatar", value: "10" },
    //                 { label: "Majlis Ugama Islam Singapura, Singapore", value: "11" },
    //                 { label: "Union Organization islamic de France", value: "12" },
    //                 { label: "Diyanet İşleri Başkanlığı, Turkey", value: "13" },
    //                 { label: "Spiritual Administration of Muslims of Russia", value: "14" },
    //                 { label: "Moonsighting Committee Worldwide", value: "15" },
    //                 { label: "Dubai (experimental)", value: "16" },
    //                 { label: "JAKIM, Malaysia", value: "17" },
    //                 { label: "Tunisia", value: "18" },
    //                 { label: "Algeria", value: "19" },
    //                 { label: "KEMENAG, Indonesia", value: "20" },
    //                 { label: "Morocco", value: "21" },
    //                 { label: "Comunidade Islamica de Lisboa", value: "22" },
    //                 { label: "Ministry of Awqaf, Jordan", value: "23" }
    //             ]
    //             defaultValue: ""
    //         }

    //         SelectionSetting {
    //             settingKey: "school"
    //             label: "Asr Calculation School"
    //             description: "Juristic school used to calculate the Asr prayer time."
    //             options: [
    //                 { label: "Shafi (Default)", value: "0" },
    //                 { label: "Hanafi", value: "1" }
    //             ]
    //             defaultValue: "0"
    //         }
    //     }
    // }

    StyledRect {
        width: parent.width
        height: displayColumn.implicitHeight + Theme.spacingL * 2
        radius: Theme.cornerRadius
        color: Theme.surfaceContainerHigh

        Column {
            id: displayColumn
            anchors.fill: parent
            anchors.margins: Theme.spacingL
            spacing: Theme.spacingM

            StyledText {
                text: "Display"
                font.pixelSize: Theme.fontSizeMedium
                font.weight: Font.Medium
                color: Theme.surfaceText
            }

            ToggleSetting {
                settingKey: "iconOnly"
                label: "Icon Only Mode"
                description: "Show only the prayer icon in the bar, hiding the next prayer name and countdown."
                defaultValue: false
            }

            ToggleSetting {
                settingKey: "showSeconds"
                label: "Show Seconds in Countdown"
                description: "Show seconds in the countdown timer. Disabling this also reduces CPU usage by ticking once per minute instead of every second."
                defaultValue: false
            }

            ToggleSetting {
                settingKey: "use12H"
                label: "12-Hour Format"
                description: "Display prayer times in 12-hour format instead of 24-hour"
                defaultValue: false
            }
        }
    }

    StyledRect {
        width: parent.width
        height: aboutColumn.implicitHeight + Theme.spacingL * 2
        radius: Theme.cornerRadius
        color: Theme.surface

        Column {
            id: aboutColumn
            anchors.fill: parent
            anchors.margins: Theme.spacingL
            spacing: Theme.spacingM

            Row {
                spacing: Theme.spacingM

                DIcon {
                    name: "info"
                    size: Theme.iconSize
                    color: Theme.primary
                    anchors.verticalCenter: parent.verticalCenter
                }

                StyledText {
                    text: "About Prayer Times"
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Medium
                    color: Theme.surfaceText
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            StyledText {
                text: "Displays Islamic prayer times using the Aladhan API with live countdown to the next prayer.\n\n• Fajr, Dhuhr, Asr, Maghrib, Isha — plus Imsak & Sunrise\n• Hijri & Gregorian date display\n• Desktop notifications 15 minutes before prayer and at prayer time\n• Configurable calculation method and Asr juristic school\n\nData provided by aladhan.com"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
                wrapMode: Text.WordWrap
                width: parent.width
                lineHeight: 1.4
            }
        }
    }
}
