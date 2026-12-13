import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import "components" as Components


PlasmoidItem {
    id: root
    width: iconAndTem.width


    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground | PlasmaCore.Types.ConfigurableBackground
    preferredRepresentation: compactRepresentation

    property bool boldfonts: plasmoid.configuration.boldfonts
    property string temperatureUnit: plasmoid.configuration.temperatureUnit
    property string sizeFontConfg: plasmoid.configuration.sizeFontConfig


    // Shared by both representations, so the panel and the popup fetch once.
    Components.WeatherData {
        id: weatherData
    }

  compactRepresentation: CompactRepresentation {

  }
          fullRepresentation: FullRepresentation {
          }
          }
