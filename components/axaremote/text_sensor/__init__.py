import esphome.codegen as cg
from esphome.components import text_sensor
import esphome.config_validation as cv
from esphome.const import ENTITY_CATEGORY_DIAGNOSTIC, ICON_CHIP

from ..cover import AXARemoteCover

CONF_AXAREMOTE_ID = "axaremote_id"
CONF_DEVICE = "device"
CONF_FIRMWARE = "firmware"


def _info_schema(icon: str) -> cv.Schema:
    return text_sensor.text_sensor_schema(
        entity_category=ENTITY_CATEGORY_DIAGNOSTIC, icon=icon
    )


CONFIG_SCHEMA = cv.Schema(
    {
        cv.GenerateID(CONF_AXAREMOTE_ID): cv.use_id(AXARemoteCover),
        cv.Optional(CONF_DEVICE): _info_schema("mdi:information-outline"),
        cv.Optional(CONF_FIRMWARE): _info_schema(ICON_CHIP),
    }
)


async def to_code(config):
    parent = await cg.get_variable(config[CONF_AXAREMOTE_ID])
    if device_config := config.get(CONF_DEVICE):
        sens = await text_sensor.new_text_sensor(device_config)
        cg.add(parent.set_device_text_sensor(sens))
    if firmware_config := config.get(CONF_FIRMWARE):
        sens = await text_sensor.new_text_sensor(firmware_config)
        cg.add(parent.set_firmware_text_sensor(sens))
