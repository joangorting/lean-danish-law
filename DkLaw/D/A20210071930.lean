import DkLaw.Basic

namespace DkLaw.D.A20210071930
open DkLaw

def law : Law :=
  ⟨"A20210071930", "/eli/lta/2021/719", "LOVH",
   "Lov om urimelig handelspraksis i relationer mellem virksomheder i landbrugs- og fødevareforsyningskæden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 9, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 8, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "6", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 3, stk. 8", "3", 2⟩, ⟨"§ 4, stk. 4", "3", 5⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 3", "6", 0⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "3", 0⟩, ⟨"§ 12, stk. 4", "6", 0⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 12, stk. 5", "12", 2⟩, ⟨"§ 12, stk. 5", "12", 4⟩, ⟨"§ 12, stk. 8", "12", 1⟩, ⟨"§ 12, stk. 8", "12", 2⟩, ⟨"§ 12, stk. 8", "12", 4⟩, ⟨"§ 12, stk. 8", "12", 5⟩, ⟨"§ 12, stk. 8", "12", 6⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "6", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 2", "19", 0⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 17", "12", 4⟩, ⟨"§ 18", "11", 2⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210071930
