import DkLaw.Basic

namespace DkLaw.D.B20220002505
open DkLaw

def law : Law :=
  ⟨"B20220002505", "/eli/lta/2022/25", "BEKH",
   "Bekendtgørelse om tilskud til projekter, som fremmer teknologier til reduktion af drivhusgasudledningen inden for landbrugssektoren", "Pyrolysepuljebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 1", "1", 3⟩, ⟨"§ 12, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 2", "7", 1⟩, ⟨"§ 12, stk. 3", "3", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 16, stk. 5", "12", 3⟩, ⟨"§ 16, stk. 5", "13", 0⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 24, stk. 2", "24", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220002505
