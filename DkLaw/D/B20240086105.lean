import DkLaw.Basic

namespace DkLaw.D.B20240086105
open DkLaw

def law : Law :=
  ⟨"B20240086105", "/eli/lta/2024/861", "BEKH",
   "Bekendtgørelse om godkendelse og kvalitetssikring af maritime kursusudbydere, kurser og prøver", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf)))) "31" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "32" ⟨"active", 5, []⟩ .leaf) "33" ⟨"active", 3, []⟩ (.node .leaf "34" ⟨"active", 3, []⟩ .leaf)) "35" ⟨"active", 3, []⟩ (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf)) "38" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf) "40" ⟨"active", 3, []⟩ (.node (.node .leaf "41" ⟨"active", 2, []⟩ .leaf) "42" ⟨"active", 2, []⟩ .leaf))) "43" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "44" ⟨"active", 3, []⟩ .leaf) "45" ⟨"active", 3, []⟩ .leaf) "46" ⟨"active", 5, []⟩ (.node (.node .leaf "47" ⟨"active", 2, []⟩ .leaf) "48" ⟨"active", 3, []⟩ .leaf)) "49" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 4", "9", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 29, stk. 4", "29", 2⟩, ⟨"§ 29, stk. 4", "29", 3⟩, ⟨"§ 31", "14", 2⟩, ⟨"§ 31", "33", 0⟩, ⟨"§ 31", "32", 0⟩, ⟨"§ 31", "17", 0⟩, ⟨"§ 31", "20", 0⟩, ⟨"§ 31", "35", 0⟩, ⟨"§ 31", "36", 0⟩, ⟨"§ 31", "21", 0⟩, ⟨"§ 31", "25", 0⟩, ⟨"§ 36, stk. 2", "21", 1⟩, ⟨"§ 36, stk. 2", "21", 2⟩, ⟨"§ 41, stk. 2", "41", 1⟩, ⟨"§ 43, stk. 1", "43", 2⟩, ⟨"§ 43, stk. 1", "43", 3⟩, ⟨"§ 43, stk. 2", "27", 0⟩, ⟨"§ 43, stk. 3", "27", 0⟩, ⟨"§ 44, stk. 2", "44", 1⟩, ⟨"§ 46, stk. 4", "46", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240086105
