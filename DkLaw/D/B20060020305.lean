import DkLaw.Basic

namespace DkLaw.D.B20060020305
open DkLaw

def law : Law :=
  ⟨"B20060020305", "/eli/lta/2006/203", "BEKH",
   "Bekendtgørelse for Færøerne om fondsmæglerselskabers og investeringsforvaltningsselskabers bogføring af og adskillelse af kundemidler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060020305
