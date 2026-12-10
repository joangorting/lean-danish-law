import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20260098229
import DkLaw.D.B20170007205
import DkLaw.D.B20180086805

namespace DkLaw.C.B20230093805
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20140043329", "8", 0⟩, ⟨"§ 8, stk. 5", "A20140043329", "24", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "70", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "67", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "71", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "67", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "69", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "71", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "38", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "42", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "35", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "43", 3⟩, ⟨"§ 2, stk. 4", "A20260098229", "70", 2⟩, ⟨"§ 8, stk. 3", "A20260098229", "112", 0⟩, ⟨"§ 10, stk. 1", "A20260098229", "70", 1⟩, ⟨"§ 10, stk. 1", "A20260098229", "67", 0⟩, ⟨"§ 10, stk. 1", "A20260098229", "71", 1⟩, ⟨"§ 11", "A20260098229", "73", 0⟩, ⟨"§ 11", "A20260098229", "74", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20170007205_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20170007205", "10", 1⟩, ⟨"§ 8, stk. 2", "B20170007205", "4", 0⟩, ⟨"§ 8, stk. 2", "B20170007205", "10", 2⟩, ⟨"§ 8, stk. 2", "B20170007205", "4", 2⟩, ⟨"§ 11", "B20170007205", "4", 0⟩]
def expectedExtFaults_B20170007205_0 : List ParaFault := [⟨"§ 8, stk. 2", "B20170007205 § 10", "missing_para"⟩, ⟨"§ 8, stk. 2", "B20170007205 § 10", "missing_para"⟩]
theorem ext_verified_B20170007205_0 : checkExtParaRefsTo DkLaw.D.B20170007205.law extRefs_B20170007205_0 = expectedExtFaults_B20170007205_0 := by decide +kernel

def extRefs_B20180086805_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20180086805", "6", 0⟩, ⟨"§ 8, stk. 2", "B20180086805", "6", 2⟩, ⟨"§ 11", "B20180086805", "6", 0⟩]
def expectedExtFaults_B20180086805_0 : List ParaFault := []
theorem ext_verified_B20180086805_0 : checkExtParaRefsTo DkLaw.D.B20180086805.law extRefs_B20180086805_0 = expectedExtFaults_B20180086805_0 := by decide +kernel

end DkLaw.C.B20230093805
