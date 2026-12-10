import DkLaw.Basic

namespace DkLaw.D.B20130082005
open DkLaw

def law : Law :=
  ⟨"B20130082005", "/eli/lta/2013/820", "BEKH",
   "Bekendtgørelse om skibsmeldesystemet BELTREP og sejlads under Østbroen og Vestbroen i Storebælt", "BELTREP",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 1", "13", 0⟩, ⟨"§ 2, stk. 3", "3", 1⟩, ⟨"§ 2, stk. 4", "9", 0⟩, ⟨"§ 2, stk. 4", "13", 0⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 4", "4", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130082005
