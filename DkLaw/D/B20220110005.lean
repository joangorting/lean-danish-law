import DkLaw.Basic

namespace DkLaw.D.B20220110005
open DkLaw

def law : Law :=
  ⟨"B20220110005", "/eli/lta/2022/1100", "BEKH",
   "Bekendtgørelse om prøvesprog ved prøver på børne- og undervisningsområdet for fordrevne fra Ukraine", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220110005
