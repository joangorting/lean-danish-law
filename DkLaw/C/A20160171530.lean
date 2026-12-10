import DkLaw.Basic
import DkLaw.D.A20160165830
import DkLaw.D.A20190121729
import DkLaw.D.A20230069029
import DkLaw.D.A20230070329
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429

namespace DkLaw.C.A20160171530
open DkLaw

def extRefs_A20160165830_0 : List ExtParaRef := [⟨"§ 24, stk. 6", "A20160165830", "1", 0⟩]
def expectedExtFaults_A20160165830_0 : List ParaFault := []
theorem ext_verified_A20160165830_0 : checkExtParaRefsTo DkLaw.D.A20160165830.law extRefs_A20160165830_0 = expectedExtFaults_A20160165830_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 19", "A20190121729", "71", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 19", "A20230069029", "23", 0⟩, ⟨"§ 19", "A20230069029", "19", 0⟩, ⟨"§ 19", "A20230069029", "21", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 19", "A20230070329", "13", 6⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 19", "A20240092729", "40", 0⟩, ⟨"§ 19", "A20240092729", "60", 0⟩, ⟨"§ 19", "A20240092729", "60 a", 0⟩, ⟨"§ 19", "A20240092729", "27", 0⟩, ⟨"§ 19", "A20240092729", "19 d", 0⟩, ⟨"§ 19", "A20240092729", "19 g", 0⟩, ⟨"§ 19", "A20240092729", "37", 4⟩, ⟨"§ 19", "A20240092729", "37 a", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 19", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 19", "A20260084229", "58", 0⟩, ⟨"§ 19", "A20260084229", "82", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 19", "A20260096429", "22", 2⟩, ⟨"§ 19", "A20260096429", "22", 4⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.A20160171530
