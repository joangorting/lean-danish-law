import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20170007205
import DkLaw.D.B20180086805

namespace DkLaw.C.B20230112905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20140043329", "8", 0⟩, ⟨"§ 8, stk. 5", "A20140043329", "24", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "67", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "71", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "67", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "68", 1⟩, ⟨"§ 1, stk. 2", "A20260098229", "68", 2⟩, ⟨"§ 1, stk. 2", "A20260098229", "68", 3⟩, ⟨"§ 1, stk. 2", "A20260098229", "5", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "8", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "69", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "69 a", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "71", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "38", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "42", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "35", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "43", 3⟩, ⟨"§ 2, stk. 4", "A20260098229", "70", 3⟩, ⟨"§ 8, stk. 3", "A20260098229", "112", 0⟩, ⟨"§ 10, stk. 1", "A20260098229", "70", 1⟩, ⟨"§ 10, stk. 1", "A20260098229", "67", 1⟩, ⟨"§ 10, stk. 1", "A20260098229", "71", 1⟩, ⟨"§ 10, stk. 1", "A20260098229", "69 a", 1⟩, ⟨"§ 11", "A20260098229", "73", 0⟩, ⟨"§ 11", "A20260098229", "74", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "70", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20170007205_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20170007205", "10", 1⟩, ⟨"§ 8, stk. 2", "B20170007205", "4", 0⟩, ⟨"§ 8, stk. 2", "B20170007205", "10", 2⟩, ⟨"§ 8, stk. 2", "B20170007205", "4", 2⟩, ⟨"§ 11", "B20170007205", "4", 0⟩]
def expectedExtFaults_B20170007205_0 : List ParaFault := [⟨"§ 8, stk. 2", "B20170007205 § 10", "missing_para"⟩, ⟨"§ 8, stk. 2", "B20170007205 § 10", "missing_para"⟩]
theorem ext_verified_B20170007205_0 : checkExtParaRefsTo DkLaw.D.B20170007205.law extRefs_B20170007205_0 = expectedExtFaults_B20170007205_0 := by decide +kernel

def extRefs_B20180086805_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20180086805", "6", 0⟩, ⟨"§ 8, stk. 2", "B20180086805", "6", 2⟩, ⟨"§ 11", "B20180086805", "6", 0⟩]
def expectedExtFaults_B20180086805_0 : List ParaFault := []
theorem ext_verified_B20180086805_0 : checkExtParaRefsTo DkLaw.D.B20180086805.law extRefs_B20180086805_0 = expectedExtFaults_B20180086805_0 := by decide +kernel

end DkLaw.C.B20230112905
