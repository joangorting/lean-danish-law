import DkLaw.Basic

namespace DkLaw.D.B19970106305
open DkLaw

def law : Law :=
  ⟨"B19970106305", "/eli/lta/1997/1063", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til lov om erstatning fra staten til ofre for forbrydelser", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970106305
