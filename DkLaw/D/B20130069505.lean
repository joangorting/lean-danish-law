import DkLaw.Basic

namespace DkLaw.D.B20130069505
open DkLaw

def law : Law :=
  ⟨"B20130069505", "/eli/lta/2013/695", "BEKH",
   "Bekendtgørelse om god klinisk praksis i forbindelse med kliniske forsøg med lægemidler på mennesker", "GCP-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "15", 0⟩, ⟨"§ 5, stk. 1", "16", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 4", "17", 1⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 1", "3", 0⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "6", 2⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "11", 0⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "13", 1⟩, ⟨"§ 20, stk. 1", "13", 2⟩, ⟨"§ 20, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 1", "14", 2⟩, ⟨"§ 20, stk. 1", "14", 3⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130069505
