import DkLaw.Basic

namespace DkLaw.D.B20230133505
open DkLaw

def law : Law :=
  ⟨"B20230133505", "/eli/lta/2023/1335", "BEKH",
   "Bekendtgørelse om finansiering af Styrelsen for Patientklager, Sundhedsvæsenets Disciplinærnævn, Ankenævnet for Patienterstatningen, Tvangsbehandlingsnævnet og Det Psykiatriske Ankenævn", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 4⟩, ⟨"§ 2, stk. 1", "12", 0⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "12", 0⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 18, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230133505
