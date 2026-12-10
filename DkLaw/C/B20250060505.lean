import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190092829
import DkLaw.D.A20220034130
import DkLaw.D.A20250125429

namespace DkLaw.C.B20250060505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20190092829", "39", 0⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20220034130", "145", 0⟩, ⟨"§ 9, stk. 2", "A20220034130", "119", 0⟩, ⟨"§ 9, stk. 2", "A20220034130", "122", 0⟩, ⟨"§ 10, stk. 2", "A20220034130", "117", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250125429", "10", 1⟩, ⟨"§ 2, stk. 2", "A20250125429", "11 a", 1⟩, ⟨"§ 3", "A20250125429", "10", 1⟩, ⟨"§ 3", "A20250125429", "11 a", 1⟩, ⟨"§ 7", "A20250125429", "11 a", 1⟩, ⟨"§ 7", "A20250125429", "11", 2⟩, ⟨"§ 12", "A20250125429", "63", 0⟩, ⟨"§ 12", "A20250125429", "64", 0⟩, ⟨"§ 24", "A20250125429", "65 b", 1⟩, ⟨"§ 25, stk. 4", "A20250125429", "91", 1⟩, ⟨"§ 27, stk. 1", "A20250125429", "86", 0⟩, ⟨"§ 27, stk. 4", "A20250125429", "67", 3⟩, ⟨"§ 28", "A20250125429", "86", 0⟩, ⟨"§ 32", "A20250125429", "68", 0⟩, ⟨"§ 32", "A20250125429", "71", 0⟩, ⟨"§ 33, stk. 2", "A20250125429", "72", 2⟩, ⟨"§ 35, stk. 1", "A20250125429", "73", 0⟩, ⟨"§ 35, stk. 1", "A20250125429", "79", 0⟩, ⟨"§ 36, stk. 2", "A20250125429", "86", 0⟩, ⟨"§ 39, stk. 1", "A20250125429", "84", 2⟩, ⟨"§ 39, stk. 1", "A20250125429", "84", 3⟩, ⟨"§ 39, stk. 1", "A20250125429", "84", 4⟩, ⟨"§ 39, stk. 1", "A20250125429", "84", 5⟩, ⟨"§ 39, stk. 1", "A20250125429", "84", 6⟩, ⟨"Indledning (hjemmel)", "A20250125429", "65", 0⟩, ⟨"Indledning (hjemmel)", "A20250125429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20250125429", "92", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := [⟨"§ 2, stk. 2", "A20250125429 § 10", "repealed_para"⟩, ⟨"§ 3", "A20250125429 § 10", "repealed_para"⟩]
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

end DkLaw.C.B20250060505
