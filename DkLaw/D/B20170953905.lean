import DkLaw.Basic

namespace DkLaw.D.B20170953905
open DkLaw

def law : Law :=
  ⟨"B20170953905", "/eli/retsinfo/2017/9539", "BEKH",
   "BJ 5-070.001-2017 Bestemmelser om transport af eksplosiver i jernbanetunnelerne på Storebælt og Øresund Udgave 3, 11. maj 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170953905
