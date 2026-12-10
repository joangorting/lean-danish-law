import DkLaw.Basic

namespace DkLaw.D.B20210163505
open DkLaw

def law : Law :=
  ⟨"B20210163505", "/eli/lta/2021/1635", "BEKH",
   "Bekendtgørelse om krav om etablering af målrettede efterafgrøder i planperioden 2021/2022", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 4", "2", 3⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 1", "2", 2⟩, ⟨"§ 15, stk. 1", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210163505
