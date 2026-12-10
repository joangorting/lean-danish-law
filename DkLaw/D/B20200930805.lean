import DkLaw.Basic

namespace DkLaw.D.B20200930805
open DkLaw

def law : Law :=
  ⟨"B20200930805", "/eli/retsinfo/2020/9308", "BEKH",
   "BL 6-68 Bestemmelser om godskrivning af viden, kunnen og erfaring opnået under tjeneste som pilot i det danske forsvar Udgave 3, 1. juli 2020", "BL 6-68",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200930805
