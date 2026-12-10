import DkLaw.Basic

namespace DkLaw.D.A19690001330
open DkLaw

def law : Law :=
  ⟨"A19690001330", "/eli/ltb/1969/13", "LOVH",
   "Lov om tjenestemandslønninger m.m. og klassificering af tjenestestemandsstillinger i staten folkeskolen og folkekirken (* 1) (Lønnings- og klassificeringsloven)", "Lønnings- og klassificeringsloven",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19690001330
