import DkLaw.Basic

namespace DkLaw.D.B20230054405
open DkLaw

def law : Law :=
  ⟨"B20230054405", "/eli/lta/2023/544", "BEKH",
   "Bekendtgørelse om foderkontrol, kædekontrol og fodervirksomheder med certificeret kvalitetsstyringssystem", "Foderkontrolbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "14", 1⟩, ⟨"§ 1, stk. 1", "15", 0⟩, ⟨"§ 1, stk. 3", "16", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 4", "12", 0⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 7", "6", 4⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 4", "9", 2⟩, ⟨"§ 12", "11", 3⟩, ⟨"§ 13, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 3", "9", 2⟩, ⟨"§ 13, stk. 4", "10", 3⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 4", "10", 0⟩, ⟨"§ 15", "11", 1⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230054405
