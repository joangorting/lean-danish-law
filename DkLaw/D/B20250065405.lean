import DkLaw.Basic

namespace DkLaw.D.B20250065405
open DkLaw

def law : Law :=
  ⟨"B20250065405", "/eli/lta/2025/654", "BEKH",
   "Bekendtgørelse om tilskud til projekter i sektoren for biavlsprodukter i 2026-2027", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 6, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 8, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 3, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 4", "1", 2⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 3", "9", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14", "27", 0⟩, ⟨"§ 14", "6", 3⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 5", "9", 0⟩, ⟨"§ 16, stk. 6", "12", 1⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 23", "24", 0⟩, ⟨"§ 23", "25", 0⟩, ⟨"§ 26", "9", 0⟩, ⟨"§ 28, stk. 4", "9", 0⟩, ⟨"§ 30", "27", 1⟩, ⟨"§ 31, stk. 1", "14", 0⟩, ⟨"§ 31, stk. 1", "15", 0⟩, ⟨"§ 31, stk. 1", "19", 0⟩, ⟨"§ 31, stk. 3", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250065405
