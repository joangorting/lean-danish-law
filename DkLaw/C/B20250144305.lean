import DkLaw.Basic
import DkLaw.D.A20190081729
import DkLaw.D.A20250153729
import DkLaw.D.A20250153929
import DkLaw.D.A20250154129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250144305
open DkLaw

def extRefs_A20190081729_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20190081729", "16", 0⟩, ⟨"§ 15, stk. 3", "A20190081729", "7 a", 0⟩]
def expectedExtFaults_A20190081729_0 : List ParaFault := []
theorem ext_verified_A20190081729_0 : checkExtParaRefsTo DkLaw.D.A20190081729.law extRefs_A20190081729_0 = expectedExtFaults_A20190081729_0 := by decide +kernel

def extRefs_A20250153729_0 : List ExtParaRef := [⟨"§ 1", "A20250153729", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20250153729", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20250153729", "26", 4⟩]
def expectedExtFaults_A20250153729_0 : List ParaFault := []
theorem ext_verified_A20250153729_0 : checkExtParaRefsTo DkLaw.D.A20250153729.law extRefs_A20250153729_0 = expectedExtFaults_A20250153729_0 := by decide +kernel

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"§ 1", "A20250153929", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20250153929", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250153929", "8 a", 7⟩, ⟨"Indledning (hjemmel)", "A20250153929", "22", 4⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 2", "A20250154129", "5", 0⟩, ⟨"§ 2", "A20250154129", "7", 0⟩, ⟨"§ 19, stk. 2", "A20250154129", "5", 0⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "5", 1⟩, ⟨"§ 9, stk. 4", "A20260043229", "53 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 7⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250144305
