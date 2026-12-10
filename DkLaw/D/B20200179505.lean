import DkLaw.Basic

namespace DkLaw.D.B20200179505
open DkLaw

def law : Law :=
  ⟨"B20200179505", "/eli/lta/2020/1795", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fremgangsmåden ved indeholdelse i løn m.v. for ubetalt kontrolafgift og ekspeditionsgebyr ved kørsel med tog uden for og inden for hovedstadsområdet, b", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200179505
