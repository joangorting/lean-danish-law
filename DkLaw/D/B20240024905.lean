import DkLaw.Basic

namespace DkLaw.D.B20240024905
open DkLaw

def law : Law :=
  ⟨"B20240024905", "/eli/lta/2024/249", "BEKH",
   "Bekendtgørelse om undervisning m.v. inden for forberedende voksenundervisning", "FVU-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 10, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "3", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 5", "7", 0⟩, ⟨"§ 15, stk. 3", "17", 1⟩, ⟨"§ 16, stk. 3", "15", 1⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 10", "18", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 29, stk. 1", "29", 2⟩, ⟨"§ 29, stk. 2", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240024905
