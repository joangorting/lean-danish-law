import DkLaw.Basic

namespace DkLaw.D.B20170955605
open DkLaw

def law : Law :=
  ⟨"B20170955605", "/eli/retsinfo/2017/9556", "BEKH",
   "Bestemmelser om kørsel på jernbaneinfrastruktur med togkontrol BJ 5-1-2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170955605
