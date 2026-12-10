import DkLaw.Basic

namespace DkLaw.D.A19470014130
open DkLaw

def law : Law :=
  ⟨"A19470014130", "/eli/lta/1947/141", "LOVH",
   "Lov om Bemyndigelse for Ministeren for offentlige Arbejder til Ekspropriation til Anlæg af 3. og 4. Spor paa Strækningen Hellerup - Holte (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19470014130
