import DkLaw.Basic

namespace DkLaw.D.B20120051505
open DkLaw

def law : Law :=
  ⟨"B20120051505", "/eli/lta/2012/515", "BEKH",
   "Bekendtgørelse for Færøerne om foranstaltninger mod smitsomme og andre overførbare sygdomme", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 12, stk. 2", "17", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 19", "12", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "20", 2⟩, ⟨"§ 22, stk. 1", "21", 2⟩, ⟨"§ 22, stk. 2", "20", 2⟩, ⟨"§ 22, stk. 2", "21", 2⟩, ⟨"§ 23", "3", 1⟩, ⟨"§ 23", "4", 0⟩, ⟨"§ 23", "6", 0⟩, ⟨"§ 23", "8", 0⟩, ⟨"§ 23", "10", 0⟩, ⟨"§ 23", "11", 0⟩, ⟨"§ 23", "13", 1⟩, ⟨"§ 23", "14", 2⟩, ⟨"§ 23", "16", 3⟩, ⟨"§ 23", "16", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120051505
