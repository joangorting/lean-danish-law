import DkLaw.Basic

namespace DkLaw.D.B20170058905
open DkLaw

def law : Law :=
  ⟨"B20170058905", "/eli/lta/2017/589", "BEKH",
   "Bekendtgørelse om udtømning af olie fra skibe i den eksklusive økonomiske zone ved Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170058905
