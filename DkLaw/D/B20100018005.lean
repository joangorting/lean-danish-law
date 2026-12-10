import DkLaw.Basic

namespace DkLaw.D.B20100018005
open DkLaw

def law : Law :=
  ⟨"B20100018005", "/eli/lta/2010/180", "BEKH",
   "Bekendtgørelse for Færøerne om god skik for investeringsforeninger, specialforeninger og hedgeforeninger samt udenlandske investeringsinstitutter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "3", 4⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "2", 0⟩, ⟨"§ 14, stk. 2", "4", 0⟩, ⟨"§ 14, stk. 2", "5", 1⟩, ⟨"§ 14, stk. 2", "6", 2⟩, ⟨"§ 14, stk. 2", "6", 3⟩, ⟨"§ 14, stk. 2", "7", 1⟩, ⟨"§ 14, stk. 2", "8", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100018005
