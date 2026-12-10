import DkLaw.Basic

namespace DkLaw.D.B20250181105
open DkLaw

def law : Law :=
  ⟨"B20250181105", "/eli/lta/2025/1811", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om medarbejdermøder i folkekirken og om valg af medarbejderrepræsentant i menighedsrådene og bekendtgørelse om udarbejdelse af fortegnelse over menighedsr", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250181105
