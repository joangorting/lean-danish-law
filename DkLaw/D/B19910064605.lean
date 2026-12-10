import DkLaw.Basic

namespace DkLaw.D.B19910064605
open DkLaw

def law : Law :=
  ⟨"B19910064605", "/eli/lta/1991/646", "BEKH",
   "Bekendtgørelse om udsættelse af amtskommunernes afregning af amtskommunal indkomstskat til statskassen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910064605
