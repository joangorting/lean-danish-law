import DkLaw.Basic

namespace DkLaw.D.B20210222405
open DkLaw

def law : Law :=
  ⟨"B20210222405", "/eli/lta/2021/2224", "BEKH",
   "Bekendtgørelse om anvendelse af lov om retssikkerhed ved forvaltningens anvendelse af tvangsindgreb og oplysningspligter ved tredjepartsverifikation af Den Danske Klimaskovfonds monitering af klimaeff", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210222405
