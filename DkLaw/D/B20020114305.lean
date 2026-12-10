import DkLaw.Basic

namespace DkLaw.D.B20020114305
open DkLaw

def law : Law :=
  ⟨"B20020114305", "/eli/lta/2002/1143", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til færdselsloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020114305
