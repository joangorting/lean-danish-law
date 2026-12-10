import DkLaw.Basic

namespace DkLaw.D.B20150109605
open DkLaw

def law : Law :=
  ⟨"B20150109605", "/eli/lta/2015/1096", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om elhandelsvirksomheders fakturering af omkostninger over for elforbrugere", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150109605
