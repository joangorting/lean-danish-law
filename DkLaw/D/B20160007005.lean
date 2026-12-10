import DkLaw.Basic

namespace DkLaw.D.B20160007005
open DkLaw

def law : Law :=
  ⟨"B20160007005", "/eli/lta/2016/70", "BEKH",
   "Bekendtgørelse om forsøg med produktion og distribution af ikkekommerciel lokal-tv på internettet (forsøgsordningen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 9, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "19", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5", "19", 2⟩, ⟨"§ 5", "19", 1⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 15, stk. 2", "3", 1⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 19, stk. 7", "18", 0⟩, ⟨"§ 22", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160007005
