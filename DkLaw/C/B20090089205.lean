import DkLaw.Basic
import DkLaw.D.A20190008829
import DkLaw.D.A20190008929
import DkLaw.D.A20190009029
import DkLaw.D.A20190009129
import DkLaw.D.A20190009229

namespace DkLaw.C.B20090089205
open DkLaw

def extRefs_A20190008829_0 : List ExtParaRef := [⟨"§ 1", "A20190008829", "46", 0⟩]
def expectedExtFaults_A20190008829_0 : List ParaFault := []
theorem ext_verified_A20190008829_0 : checkExtParaRefsTo DkLaw.D.A20190008829.law extRefs_A20190008829_0 = expectedExtFaults_A20190008829_0 := by decide +kernel

def extRefs_A20190008929_0 : List ExtParaRef := [⟨"§ 1", "A20190008929", "34", 0⟩, ⟨"§ 1", "A20190008929", "35", 0⟩]
def expectedExtFaults_A20190008929_0 : List ParaFault := []
theorem ext_verified_A20190008929_0 : checkExtParaRefsTo DkLaw.D.A20190008929.law extRefs_A20190008929_0 = expectedExtFaults_A20190008929_0 := by decide +kernel

def extRefs_A20190009029_0 : List ExtParaRef := [⟨"§ 1", "A20190009029", "24", 0⟩, ⟨"§ 1", "A20190009029", "25", 0⟩, ⟨"§ 1", "A20190009029", "67", 0⟩, ⟨"§ 1", "A20190009029", "91", 0⟩, ⟨"Indledning (hjemmel)", "A20190009029", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20190009029", "7", 4⟩]
def expectedExtFaults_A20190009029_0 : List ParaFault := []
theorem ext_verified_A20190009029_0 : checkExtParaRefsTo DkLaw.D.A20190009029.law extRefs_A20190009029_0 = expectedExtFaults_A20190009029_0 := by decide +kernel

def extRefs_A20190009129_0 : List ExtParaRef := [⟨"§ 1", "A20190009129", "25", 0⟩, ⟨"§ 1", "A20190009129", "34", 2⟩, ⟨"§ 1", "A20190009129", "34", 63⟩]
def expectedExtFaults_A20190009129_0 : List ParaFault := [⟨"§ 1", "A20190009129 § 34, stk. 63", "stk_out_of_range"⟩]
theorem ext_verified_A20190009129_0 : checkExtParaRefsTo DkLaw.D.A20190009129.law extRefs_A20190009129_0 = expectedExtFaults_A20190009129_0 := by decide +kernel

def extRefs_A20190009229_0 : List ExtParaRef := [⟨"§ 1", "A20190009229", "17", 0⟩]
def expectedExtFaults_A20190009229_0 : List ParaFault := []
theorem ext_verified_A20190009229_0 : checkExtParaRefsTo DkLaw.D.A20190009229.law extRefs_A20190009229_0 = expectedExtFaults_A20190009229_0 := by decide +kernel

end DkLaw.C.B20090089205
