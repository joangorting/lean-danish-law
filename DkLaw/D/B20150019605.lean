import DkLaw.Basic

namespace DkLaw.D.B20150019605
open DkLaw

def law : Law :=
  ⟨"B20150019605", "/eli/lta/2015/196", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indretning m.v. af trykbærende udstyr på faste offshoreanlæg", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150019605
