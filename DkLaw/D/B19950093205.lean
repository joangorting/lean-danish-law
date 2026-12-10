import DkLaw.Basic

namespace DkLaw.D.B19950093205
open DkLaw

def law : Law :=
  ⟨"B19950093205", "/eli/lta/1995/932", "BEKH",
   "Bekendtgørelse om Arbejdsmarkedets Tillægspension om afgangsordenen for arbejdsgiver- og lønmodtagerrepræsentanterne af ATP's repræsentantskab og bestyrelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950093205
