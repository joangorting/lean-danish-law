import DkLaw.Basic

namespace DkLaw.D.B20200014205
open DkLaw

def law : Law :=
  ⟨"B20200014205", "/eli/lta/2020/142", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om betalinger for færdigbehandlede patienter, indlagte på hospice og genoptræning på specialiseret niveau, herunder om betalinger for ydelsesåret 2019", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200014205
