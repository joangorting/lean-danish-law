import DkLaw.Basic

namespace DkLaw.D.B20170144205
open DkLaw

def law : Law :=
  ⟨"B20170144205", "/eli/lta/2017/1442", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fordeling af midler til velgørende foreninger m.v. i stedet for udlodninger fra spillehaller", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170144205
