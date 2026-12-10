import DkLaw.Basic

namespace DkLaw.D.B20000051305
open DkLaw

def law : Law :=
  ⟨"B20000051305", "/eli/lta/2000/513", "BEKH",
   "Bekendtgørelse om vedtægt for samarbejde mellem provstiudvalg", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "17 d", 2⟩, ⟨"§ 2, stk. 1", "17 d", 6⟩, ⟨"§ 2, stk. 1", "17 d", 3⟩, ⟨"§ 2, stk. 1", "17 d", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 17 d", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 17 d", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 17 d", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 17 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000051305
