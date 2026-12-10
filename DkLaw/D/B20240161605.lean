import DkLaw.Basic

namespace DkLaw.D.B20240161605
open DkLaw

def law : Law :=
  ⟨"B20240161605", "/eli/lta/2024/1616", "BEKH",
   "Bekendtgørelse om pulje til udvikling, produktion og lancering af danske digitale spil", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 7, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10", "4", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240161605
