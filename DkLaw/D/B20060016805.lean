import DkLaw.Basic

namespace DkLaw.D.B20060016805
open DkLaw

def law : Law :=
  ⟨"B20060016805", "/eli/lta/2006/168", "BEKH",
   "Bekendtgørelse for Færøerne om investeringsforeningers fastsættelse af handelsværdien og opgørelse af den foranstående gæld i fast ejendom i Danmark og på Færøerne samt om garantier for pantebreve", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060016805
