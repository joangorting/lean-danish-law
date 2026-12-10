import DkLaw.Basic

namespace DkLaw.D.B20190075305
open DkLaw

def law : Law :=
  ⟨"B20190075305", "/eli/lta/2019/753", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza ved Fuglebjerg i Næstved Kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190075305
