import DkLaw.Basic
import DkLaw.D.A20230000429
import DkLaw.D.A20230063929
import DkLaw.D.A20240092729
import DkLaw.D.A20240103129
import DkLaw.D.B20160093605
import DkLaw.D.B20210052105
import DkLaw.D.B20250166905
import DkLaw.D.B20250167005

namespace DkLaw.C.B20240077405
open DkLaw

def extRefs_A20230000429_0 : List ExtParaRef := [⟨"§ 3", "A20230000429", "8", 0⟩, ⟨"§ 5, stk. 1", "A20230000429", "15", 1⟩, ⟨"§ 5, stk. 4", "A20230000429", "15", 1⟩]
def expectedExtFaults_A20230000429_0 : List ParaFault := []
theorem ext_verified_A20230000429_0 : checkExtParaRefsTo DkLaw.D.A20230000429.law extRefs_A20230000429_0 = expectedExtFaults_A20230000429_0 := by decide +kernel

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20230063929", "46", 2⟩, ⟨"§ 5, stk. 1", "A20230063929", "6 a", 1⟩, ⟨"§ 5, stk. 1", "A20230063929", "6 a", 2⟩, ⟨"§ 5, stk. 1", "A20230063929", "7", 0⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20240092729", "65", 3⟩, ⟨"§ 5, stk. 1", "A20240092729", "29 a", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 5⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_B20160093605_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20160093605", "2", 0⟩]
def expectedExtFaults_B20160093605_0 : List ParaFault := []
theorem ext_verified_B20160093605_0 : checkExtParaRefsTo DkLaw.D.B20160093605.law extRefs_B20160093605_0 = expectedExtFaults_B20160093605_0 := by decide +kernel

def extRefs_B20210052105_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "B20210052105", "9", 1⟩, ⟨"§ 5, stk. 1", "B20210052105", "4", 0⟩, ⟨"§ 5, stk. 1", "B20210052105", "7", 0⟩, ⟨"§ 5, stk. 1", "B20210052105", "10", 1⟩]
def expectedExtFaults_B20210052105_0 : List ParaFault := []
theorem ext_verified_B20210052105_0 : checkExtParaRefsTo DkLaw.D.B20210052105.law extRefs_B20210052105_0 = expectedExtFaults_B20210052105_0 := by decide +kernel

def extRefs_B20250166905_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "B20250166905", "7", 2⟩]
def expectedExtFaults_B20250166905_0 : List ParaFault := []
theorem ext_verified_B20250166905_0 : checkExtParaRefsTo DkLaw.D.B20250166905.law extRefs_B20250166905_0 = expectedExtFaults_B20250166905_0 := by decide +kernel

def extRefs_B20250167005_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "B20250167005", "4", 2⟩]
def expectedExtFaults_B20250167005_0 : List ParaFault := []
theorem ext_verified_B20250167005_0 : checkExtParaRefsTo DkLaw.D.B20250167005.law extRefs_B20250167005_0 = expectedExtFaults_B20250167005_0 := by decide +kernel

end DkLaw.C.B20240077405
