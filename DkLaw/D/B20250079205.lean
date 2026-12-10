import DkLaw.Basic

namespace DkLaw.D.B20250079205
open DkLaw

def law : Law :=
  ⟨"B20250079205", "/eli/lta/2025/792", "BEKH",
   "Bekendtgørelse om krav til certifikater om bord på skibe, krav til skibsophugningsanlæg og udpegning af kompetente myndigheder efter skibsophugningsforordningen og Hongkongkonventionen mv.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 5, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 28, stk. 4", "28", 1⟩, ⟨"§ 28, stk. 4", "28", 3⟩, ⟨"§ 31, stk. 1", "6", 0⟩, ⟨"§ 31, stk. 1", "7", 0⟩, ⟨"§ 31, stk. 1", "8", 0⟩, ⟨"§ 31, stk. 1", "13", 0⟩, ⟨"§ 31, stk. 1", "14", 1⟩, ⟨"§ 31, stk. 1", "14", 2⟩, ⟨"§ 31, stk. 1", "15", 0⟩, ⟨"§ 31, stk. 1", "17", 0⟩, ⟨"§ 31, stk. 1", "19", 1⟩, ⟨"§ 31, stk. 1", "19", 2⟩, ⟨"§ 31, stk. 1", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250079205
