import DkLaw.Basic

namespace DkLaw.D.B20190090705
open DkLaw

def law : Law :=
  ⟨"B20190090705", "/eli/lta/2019/907", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om foranstaltninger til bekæmpelse af San Jose-skjoldlusen og bekendtgørelse om bekæmpelse af nellikeviklere", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190090705
