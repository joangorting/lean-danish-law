import DkLaw.Basic

namespace DkLaw.D.B19760047605
open DkLaw

def law : Law :=
  ⟨"B19760047605", "/eli/lta/1976/476", "BEKH",
   "Bekendtgørelse om myndighed til at anvende disciplinarmidler over for civile værnepligtige", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19760047605
