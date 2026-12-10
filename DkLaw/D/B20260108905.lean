import DkLaw.Basic

namespace DkLaw.D.B20260108905
open DkLaw

def law : Law :=
  ⟨"B20260108905", "/eli/lta/2026/1089", "BEKH",
   "Bekendtgørelse om undersøgelser af konkrete tilsætningsstoffer i tobaksvarer og nærmere krav til mærkning og emballering af cigaretter og rulletobak, standardisering af enkeltstyk cigaretter og enkelt", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 32, stk. 1", "8", 0⟩, ⟨"§ 32, stk. 1", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260108905
