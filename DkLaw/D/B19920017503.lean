import DkLaw.Basic

namespace DkLaw.D.B19920017503
open DkLaw

def law : Law :=
  ⟨"B19920017503", "/eli/lta/1992/175", "ANDH",
   "Anordning om ophør af gyldighed af lov om forbud mod indførsel af kul fra Den Sydafrikanske Republik og lov om forbud mod handel med Den Sydafrikanske Republik", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920017503
