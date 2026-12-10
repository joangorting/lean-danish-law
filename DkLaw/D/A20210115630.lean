import DkLaw.Basic

namespace DkLaw.D.A20210115630
open DkLaw

def law : Law :=
  ⟨"A20210115630", "/eli/lta/2021/1156", "LOVH",
   "Lov om leverandørsikkerhed i den kritiske teleinfrastruktur", "Telesikkerhedsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 5, stk. 1", "13", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 2", "8", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12", "8", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "2", 1⟩, ⟨"§ 15", "3", 1⟩, ⟨"§ 15", "3", 2⟩, ⟨"§ 16", "2", 1⟩, ⟨"§ 16", "3", 1⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 2", "3", 0⟩, ⟨"§ 17, stk. 2", "17", 0⟩, ⟨"§ 17, stk. 2", "19", 0⟩, ⟨"§ 17, stk. 3", "1", 0⟩, ⟨"§ 17, stk. 3", "3", 0⟩, ⟨"§ 17, stk. 3", "17", 0⟩, ⟨"§ 17, stk. 3", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210115630
