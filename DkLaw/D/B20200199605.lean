import DkLaw.Basic

namespace DkLaw.D.B20200199605
open DkLaw

def law : Law :=
  ⟨"B20200199605", "/eli/lta/2020/1996", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anerkendt arbejdsmiljøcertifikat opnået gennem inspektion samt krav til inspektionsorganernes kontrol af virksomhederne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200199605
