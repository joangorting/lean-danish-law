import DkLaw.Basic

namespace DkLaw.D.B20240084005
open DkLaw

def law : Law :=
  ⟨"B20240084005", "/eli/lta/2024/840", "BEKH",
   "Bekendtgørelse om sikkerhedsstillelse efter udlændingelovens § 9, stk. 4, eller § 9 c, stk. 1, 2. pkt., jf. § 9, stk. 4, til dækning af offentlige udgifter til hjælp efter lov om aktiv socialpolitik e", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "18", 0⟩, ⟨"§ 6, stk. 2", "19", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 3", "9", 0⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "9", 0⟩, ⟨"§ 7, stk. 5", "8", 0⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 7, stk. 8", "9", 0⟩, ⟨"§ 7, stk. 8", "10", 0⟩, ⟨"§ 7, stk. 8", "12", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "10", 0⟩, ⟨"§ 8", "12", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "17", 0⟩, ⟨"§ 14, stk. 2", "9", 0⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "12", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 1", "16", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "9", 0⟩, ⟨"§ 16, stk. 4", "10", 0⟩, ⟨"§ 16, stk. 4", "12", 0⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 17", "14", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 17", "16", 3⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 4", "9", 0⟩, ⟨"§ 18, stk. 4", "10", 0⟩, ⟨"§ 18, stk. 4", "12", 0⟩, ⟨"§ 18, stk. 4", "6", 1⟩, ⟨"§ 19, stk. 1", "6", 2⟩, ⟨"§ 19, stk. 1", "9", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "1", 0⟩, ⟨"§ 19, stk. 2", "6", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 3", "16", 3⟩, ⟨"§ 20, stk. 4", "18", 4⟩, ⟨"§ 20, stk. 4", "19", 0⟩, ⟨"§ 20, stk. 5", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240084005
