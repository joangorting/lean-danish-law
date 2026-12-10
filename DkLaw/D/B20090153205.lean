import DkLaw.Basic

namespace DkLaw.D.B20090153205
open DkLaw

def law : Law :=
  ⟨"B20090153205", "/eli/lta/2009/1532", "BEKH",
   "Bekendtgørelse om overførsel af 450 mio. kr. fra Arbejdsmarkedets Feriefonds formue til statskassen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090153205
