import DkLaw.Basic
import DkLaw.D.A19860063729
import DkLaw.D.A20200202029
import DkLaw.D.A20210112229
import DkLaw.D.A20210134729
import DkLaw.D.A20260043229

namespace DkLaw.C.B20200152505
open DkLaw

def extRefs_A19860063729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19860063729", "14", 0⟩]
def expectedExtFaults_A19860063729_0 : List ParaFault := []
theorem ext_verified_A19860063729_0 : checkExtParaRefsTo DkLaw.D.A19860063729.law extRefs_A19860063729_0 = expectedExtFaults_A19860063729_0 := by decide +kernel

def extRefs_A20200202029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20200202029", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200202029", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20200202029", "10", 0⟩]
def expectedExtFaults_A20200202029_0 : List ParaFault := []
theorem ext_verified_A20200202029_0 : checkExtParaRefsTo DkLaw.D.A20200202029.law extRefs_A20200202029_0 = expectedExtFaults_A20200202029_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20210112229", "35", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20210134729", "54", 1⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20260043229", "207", 0⟩, ⟨"§ 12, stk. 3", "A20260043229", "213", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20200152505
